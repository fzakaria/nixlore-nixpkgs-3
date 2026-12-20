From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terrascope: init at 1.1.0
Date: Sun, 20 Dec 2026 20:28:41 +0000
Message-ID: <573419.rc4994862100@nixpkgs.nixlore.dev>
In-Reply-To: <573419.patch.3db263829335@nixpkgs.nixlore.dev>
References: <573419@nixpkgs.nixlore.dev> <573419.patch.3db263829335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573419#discussion_r4994862100
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terrascope/package.nix b/pkgs/by-name/te/terrascope/package.nix

```suggestion
  pythonImportsCheck = [
    "terrascope"
  ];

  nativeCheckInputs = with python3Packages; [
    pyte
    pytestCheckHook
  ];

  disabledTests = [
    "test_project_version_without_a_toml_parser"
  ];
```

Run tests
