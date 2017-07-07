From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab runs with errors, not web accessible
Date: Fri, 07 Jul 2017 17:46:43 +0000
Message-ID: <26610.c313748582@nixpkgs.nixlore.dev>
In-Reply-To: <26610@nixpkgs.nixlore.dev>
References: <26610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26610#issuecomment-313748582
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your gitlab instance is working just fine ! However, it's probably listening on a unix socket, at `/run/gitlab/gitlab-workhorse.socket`. You're supposed to put it behind an nginx reverse proxy, with something like : 

```
    upstream gitlab-workhorse {                                                                                                        
      server unix:/run/gitlab/gitlab-workhorse.socket fail_timeout=0;                                                                  
    }                                                                                                                                  
    server {                                                                                                                           
      listen 80;                                                                                                                       
      listen [::]:80;                                                                                        
      location / {                                                                                                                     
        client_max_body_size 0;                                                                                                        
        gzip off;                                                                                                                      
                                                                                                                                       
        proxy_read_timeout 300;                                                                                                        
        proxy_connect_timeout 300;                                                                                                     
        proxy_redirect off;                                                                                                            
                                                                                                                                       
        proxy_http_version 1.1;                                                                                                        
                                                                                                                                       
        proxy_set_header Host $http_host;                                                                                              
        proxy_set_header X-Real-IP $remote_addr;                                                                                       
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;                                                                   
        proxy_set_header X-Forwarded-Proto $scheme;                                                                                    
                                                                                                                                       
        proxy_pass http://gitlab-workhorse;                                                                                            
      }                                                                                                                                
                                                                                                                                       
      error_page 404 /404.html;                                                                                                        
      error_page 422 /422.html;                                                                                                        
      error_page 500 /500.html;                                                                                                        
      error_page 502 /502.html;                                                                                                        
      error_page 503 /503.html;                                                                                                        
      location ~ ^/(404|422|500|502|503)\.html$ {                                                                                      
        root ${config.services.gitlab.packages.gitlab}/share/gitlab/public;                                                            
        internal;                                                                                                                      
      }                                                                                                                                
    }                                                                                                                                  

```

This is a bug in the nixos service. We should make workhorse listen to whatever port you selected.
