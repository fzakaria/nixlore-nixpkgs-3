From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Tue, 15 Jan 2019 19:50:10 +0000
Message-ID: <53938.c454526982@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-454526982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
git bisect start
git bisect good d3d64d0ea1c2fecc19186067337b962f6ac7a474
git bisect bad e0fad4b9
git bisect run nix-build -A quodlibet
```

but I guess it might make more sense to skip the builds where dependencies failed by running something like:

```shell
#!/bin/sh
out="$(nix-build -A quodlibet 2>&1)"
status="$?"
echo "$out" | tail
echo "status: $status"
# if dependencies cannot be found, skip the step
echo "$out" | grep "dependencies couldn't be built" && exit 125
# else return the original status
exit $status
```
