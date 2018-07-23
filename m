From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 23 Jul 2018 09:03:13 +0000
Message-ID: <5832.c406989741@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-406989741
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Can you reopen this? 

I have the following in my configuration, which is otherwise a correct configuration (i.e. stopping and starting nginx does work):

```
   listen ${config.networking.privateIPv4}:${toString 10000};
```

I suspect the error is triggered when the nginx package is upgraded. In my case it happened during a nixops operation to deploy a machine. Behaviour such as this also breaks the nixops "contract", where deploying 1 time or N times shouldn't matter, i.e. completely defeating the point of NixOS. 

```
Jul 23 10:05:06 webserver systemd[1]: Starting Nginx Web Server...
Jul 23 10:05:06 webserver nginx-pre-start[6991]: nginx: the configuration file /nix/store/cjm33ybxlh678fpn7sslxn6c5p51clqv-nginx.conf syntax is ok
Jul 23 10:05:06 webserver nginx-pre-start[6991]: 2018/07/23 10:05:06 [emerg] 7003#7003: bind() to 172.31.49.74:10000 failed (99: Cannot assign requested address)
Jul 23 10:05:06 webserver nginx-pre-start[6991]: nginx: configuration file /nix/store/cjm33ybxlh678fpn7sslxn6c5p51clqv-nginx.conf test failed
Jul 23 10:05:06 webserver systemd[1]: nginx.service: Control process exited, code=exited status=1
Jul 23 10:05:06 webserver systemd[1]: nginx.service: Failed with result 'exit-code'.
Jul 23 10:05:06 webserver systemd[1]: Failed to start Nginx Web Server.
Jul 23 10:05:16 webserver systemd[1]: nginx.service: Service hold-off time over, scheduling restart.
Jul 23 10:05:16 webserver systemd[1]: nginx.service: Scheduled restart job, restart counter is at 1.
```

## Technical details
- system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                  
 - host os: `Linux 4.14.32, NixOS, 18.03.git.d6c6c7f (Impala)`                                                                                                                                                                                                                                                               
 - multi-user?: `no`                                                                                                                                                                                                                                                                                                         
 - sandbox: `yes`                                                                                                                                                                                                                                                                                                            
 - version: `nix-env (Nix) 2.0.4`                                                                                                                                                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
