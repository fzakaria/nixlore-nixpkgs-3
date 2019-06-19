From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Wed, 19 Jun 2019 22:02:48 +0000
Message-ID: <49683.c503763410@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-503763410
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing the following behavior without using `-u`, if i run the same singularity exec command multiple times, sometimes it will work, and other times I'll get this error:

```
standard error:  
[31mFATAL:  [0m container creation failed: mount error: can't mount image /proc/self/fd/8: failed to find loop device: Failed to set loop flags on loop device: resource temporarily unavailable```
```

For instance:

```

[ccrs@ccrs-demo:~/CCRS]$ singularity exec --containall   -H /tmp/.xsede-job-runner/589b9ed8-c31c-4b41-ae6f-4a7cd32dc9ff /home/ccrs/SING_IMAGES/vsoch-pokemon-master-latest.simg pwd
/tmp/.xsede-job-runner/589b9ed8-c31c-4b41-ae6f-4a7cd32dc9ff

[ccrs@ccrs-demo:~/CCRS]$ singularity exec --containall   -H /tmp/.xsede-job-runner/589b9ed8-c31c-4b41-ae6f-4a7cd32dc9ff /home/ccrs/SING_IMAGES/vsoch-pokemon-master-latest.simg pwd
/tmp/.xsede-job-runner/589b9ed8-c31c-4b41-ae6f-4a7cd32dc9ff

[ccrs@ccrs-demo:~/CCRS]$ singularity exec --containall   -H /tmp/.xsede-job-runner/589b9ed8-c31c-4b41-ae6f-4a7cd32dc9ff /home/ccrs/SING_IMAGES/vsoch-pokemon-master-latest.simg pwd
FATAL:   container creation failed: mount error: can't mount image /proc/self/fd/8: failed to find loop device: Failed to set loop flags on loop device: resource temporarily unavailable

```
