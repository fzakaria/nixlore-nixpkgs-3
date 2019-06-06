From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm: 2.11.0 -> 2.13.0
Date: Thu, 06 Jun 2019 12:57:47 +0000
Message-ID: <56837.c499482293@nixpkgs.nixlore.dev>
In-Reply-To: <56837@nixpkgs.nixlore.dev>
References: <56837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56837#issuecomment-499482293
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `2.11.0` helm in `nixpkgs` is quite buggy. 

For example the `version` does not match semver scheme. 
```
helm version
Client: &version.Version{SemVer:"v2.11.0+unreleased", GitCommit:"", GitTreeState:""} 
```
That leads to errors:
```
brodul:code/ $ helm tiller install
Installed Helm version &version.Version{SemVer
Installed Tiller version v2.11.0+unreleased
Installing Tiller v&ersion.Version{SemVer ...
version &ersion.Version{SemVer does not match the semver scheme 'X.Y.Z(-PRERELEASE)(+BUILD)'. See help for more information.                                            
Error: plugin "tiller" exited with error

```
