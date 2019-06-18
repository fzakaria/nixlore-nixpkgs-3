From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Tue, 18 Jun 2019 16:27:25 +0000
Message-ID: <49683.c503211128@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-503211128
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this ins't resolved in Singularity 3.0.1 in NixOS;

```
$ singularity shell library://sylabsed/examples/lolcow 
WARNING: Authentication token file not found : Only pulls of public images will succeed
INFO:    Downloading library image                                       
 79.91 MiB / 79.91 MiB [==================================================================================================================================] 100.00% 105.19 MiB/s 0s
ERROR  : Failed to set effective UID to 0                                 
                                               
```

I'm also trying running in a user namepace as a workaround (`-u`), but this gave an error:

```
$ singularity shell -u library://sylabsed/examples/lolcow
WARNING: Authentication token file not found : Only pulls of public images will succeed
FATAL:   container creation failed: /var/singularity/mnt/session is not a directory or doesn't exists    
```

So I added `mkdir -p /var/singularity/mnt/session` to `system.activationScripts`, but then am stuck at (https://github.com/sylabs/singularity/issues/3750)

```
$ singularity shell -u library://sylabsed/examples/lolcow
WARNING: Authentication token file not found : Only pulls of public images will succeed
FATAL:   container creation failed: mount error: can't mount image /proc/self/fd/8: failed to find loop device: could not attach image file too loop device: permission denied    
```
