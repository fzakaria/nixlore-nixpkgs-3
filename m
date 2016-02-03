From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Wed, 03 Feb 2016 23:34:29 +0000
Message-ID: <12743.c179531281@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-179531281
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor apologies for being so dense but I still don't understand :)

 The jenkins version is `1.643`:

```
  name = "jenkins-${version}";
  version = "1.643";
```

Plugins have their own versions, e.g. `github-api` has version [1.72](https://github.com/teh/nixpkgs/blob/jenkins-boto/pkgs/development/tools/continuous-integration/jenkins-plugins/default.nix#L2905)

Do you want me to rewrite the github version from 1.72 to 1.643? The war URL (http://mirrors.jenkins-ci.org/war/1.643/) seems to contain only one file (jenkins), not a list of plugins tied to that specific version of jenkins.

For the last point: I added a header to the jenkins-plugins/default.nix indicating that the packages are auto-generated, and where to find the script to re-generate them.
