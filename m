From: "behrica" <behrica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timedated can't start because of missing /etc/localtime
Date: Sun, 21 Jan 2024 10:33:16 +0000
Message-ID: <67673.c1902586855@nixpkgs.nixlore.dev>
In-Reply-To: <67673@nixpkgs.nixlore.dev>
References: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673#issuecomment-1902586855
X-GitHub-Login: behrica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is still present in  23.11.

I needed to do various settings, to get it working:
```
 
services.localtimed.enable = true;
  services.geoclue2.enable = true;
  services.avahi = {
    enable = true;
     };
time.timeZone = "Europe/Amsterdam";     
```

not sure, if all are needed, at least "time.timeZone" was required to get a `/etc/localtime`.
The other I put in to get rid of errors, in starting of services

My use-case was as well to get `singularity/apptainer` working. It seems to try to bind-mount by default `/etc/localtime` when running a container, which fails if file not present
