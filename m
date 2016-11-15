From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage does not handle "/"
Date: Tue, 15 Nov 2016 14:39:57 +0000
Message-ID: <20435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20435
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the expression `testImage` as the right hand side of a `fromImage` of dockerTools.pullImage.

```
 testImage = dockerTools.pullImage {
    imageName = "nightscape/nix-in-docker"; 
    sha256 = "78029a6894d6778e880a2e37e99b0e5503f5e99cf1cfc11935160add2faa3487";
};
```
I am using master, but this also is the case for 16.09. I am running NixOS 16.09. 

I did `docker pull nightscape/nix-in-docker` (exit status 0). 

Then I expected that `nix-build file.nix` would use the docker image as downloaded, but instead I got: 

```
error: invalid character ‘/’ in name ‘nightscape/nix-in-docker-latest’
```
This error is generated within Nix: (the package manager) 
```
src/libstore/store-api.cc
95:            throw Error(format("invalid character ‘%1%’ in name ‘%2%’")
```

Expected behaviour is that I can fill in any string no the right handside of `imageName`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20435
