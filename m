From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Tue, 20 Aug 2019 19:24:57 +0000
Message-ID: <66496.rc315863040@nixpkgs.nixlore.dev>
In-Reply-To: <66496.patch.92442b4377bc@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev> <66496.patch.92442b4377bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#discussion_r315863040
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -31,6 +31,10 @@ let
>  
>      outputs = ["out" "man" "pause"];
>  
> +    preBuild = ''
> +      export HOME=$PWD

It's `go env` that breaks the sandbox. The problem can also be fixed with something like:
```
    substituteInPlace "hack/lib/golang.sh" \
      --replace 'echo "$(go env GOHOSTOS)/$(go env GOHOSTARCH)"' 'echo "${go.GOOS}/${go.GOARCH}"'
```
Overriding $HOME is fine by me as well, but perhaps the above can help with the other build issues you are seeing?
