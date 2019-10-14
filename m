From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Mon, 14 Oct 2019 23:29:05 +0000
Message-ID: <70909.rc334699781@nixpkgs.nixlore.dev>
In-Reply-To: <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.patch.bb553bb87eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r334699781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25048,4 +25048,5 @@ in
>  
>    keycard-cli = callPackage ../tools/security/keycard-cli {};
>  
> +  streamlit = callPackage ../applications/science/machine-learning/streamlit { };

python2 is EOL in 2.5 months, just take care of this now.

Also, I would use the python3Packages.callPackage, it will be as if it was being installed from the python-modules directory
```suggestion
  streamlit = python3Packages.callPackage ../applications/science/machine-learning/streamlit { };
```

if you do this, then you will have to list the python packages individually in your expression.
