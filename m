From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 03:33:41 +0000
Message-ID: <32732.c352157623@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352157623
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` accepts `netrcPhase` which is responsible for creating a `netrc` file in the form:
```
machine github.com
  login username
  password password1
machine github.company.com
  login corporate
  password password2
```
and `netrcImpureEnvVars` which lists environment variables of the machine starting the build that will be accessible to the `netrcPhase`. You can build your authenticating fetcher from this. The only restriction is that if some users want to build in the sandbox, all authenticating information must be available in the environment variables as sandbox will not let you access arbitrary files.
