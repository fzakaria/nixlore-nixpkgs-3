From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.2 -> 3.43.12 and wrap the downloaded binary
Date: Sun, 09 Oct 2016 15:30:45 +0000
Message-ID: <18532.c252493109@nixpkgs.nixlore.dev>
In-Reply-To: <18532@nixpkgs.nixlore.dev>
References: <18532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18532#issuecomment-252493109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the meantime this is, what I use instead:

``` bash
# bashrc/zshrc
heroku(){                                                                                                                                                                    
  docker run -it --rm -u $(id -u):$(id -g) -w "$HOME" \                                                                                                                      
    -v /etc/passwd:/etc/passwd:ro \                                                                                                                                          
    -v /etc/group:/etc/group:ro \                                                                                                                                            
    -v /etc/localtime:/etc/localtime:ro \                                                                                                                                    
    -v /home:/home \                                                                                                                                                         
    -v /tmp:/tmp \                                                                                                                                                           
    -v /run/user/$(id -u):/run/user/$(id -u) \                                                                                                                               
    --name heroku \                                                                                                                                                          
    johnnagro/heroku-toolbelt "$@"                                                                                                                                           
} 
```
