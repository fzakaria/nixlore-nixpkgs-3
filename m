From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH is not available in environment when using python.buildEnv or python.withPackages
Date: Fri, 21 Jul 2023 03:45:46 +0000
Message-ID: <61144.c1644942671@nixpkgs.nixlore.dev>
In-Reply-To: <61144@nixpkgs.nixlore.dev>
References: <61144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61144#issuecomment-1644942671
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a shell I don't think you need the wrappers:

```
  mkShell {
    propagatedBuildInputs = [
      R
      rPackages.reticulate
      rPackages.keras
      python3
      python3Packages.keras
      python3Packages.tensorflow
    ];
  }
```
