From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack_1_2_0 fails to build on OSX
Date: Thu, 20 Oct 2016 11:34:23 +0000
Message-ID: <18942.c255081245@nixpkgs.nixlore.dev>
In-Reply-To: <18942@nixpkgs.nixlore.dev>
References: <18942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18942#issuecomment-255081245
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by 56ea4f809829bab879ac6e97fe56d061f21ed195:

```
latitude:~/.nix-defexpr$ git checkout master 
Already on 'master'
Your branch is up-to-date with 'origin/master'.
latitude:~/.nix-defexpr$ git pull 
remote: Counting objects: 11, done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 11 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (11/11), done.
From github.com:NixOS/nixpkgs
   0746040..5c3a6d6  master     -> origin/master
First, rewinding head to replay your work on top of it...
Fast-forwarded master to 5c3a6d6802548418539c912a27323d795f33efb0.
latitude:~/.nix-defexpr$ nix-build --no-out-link ~/.nix-defexpr -A stack
these paths will be fetched (0.00 MiB download, 19.65 MiB unpacked):
  /nix/store/jhll8q2fvzannxkxfsw8whgn3mfh1jr5-stack-1.2.0
fetching path ‘/nix/store/jhll8q2fvzannxkxfsw8whgn3mfh1jr5-stack-1.2.0’...

*** Downloading ‘http://hydra.cryp.to/nar/jhll8q2fvzannxkxfsw8whgn3mfh1jr5-stack-1.2.0’ (signed by ‘hydra.cryp.to-1’) to ‘/nix/store/jhll8q2fvzannxkxfsw8whgn3mfh1jr5-stack-1.2.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4187k    0 4187k    0     0   607k      0 --:--:--  0:00:06 --:--:--  770k

/nix/store/jhll8q2fvzannxkxfsw8whgn3mfh1jr5-stack-1.2.0
```
