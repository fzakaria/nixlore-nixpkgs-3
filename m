From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix: solaar 0.9.2
Date: Sat, 30 Jan 2016 01:13:13 +0000
Message-ID: <12685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12685
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is (partial) fix for https://github.com/NixOS/nixpkgs/pull/12221 which was completely broken as @vcunat noticed.

There are two applications inside, solaar-cli (works fine), solaar (gtk3 gui) which does not work because of error:

```
Solaar: missing required package 'gir1.2-gtk-3.0'
```

I'm not sure what is missing, I used gobjectIntrospection, gtk3 and pygobject3 but still looks like gir files are missing. Anybody knows what could help here?

@vcunat : Thank you for checking this package. The mistake was because firstly I created a package using buildPythonPackage and installed it as root, then I was experimenting with other version of nix expression but still old version was usable even if this nix expression produced empty directory! Such a mistake :-) 
Sorry for pushing broken stuff to the repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12685
base-commit: deb6dc6aad322039367a915f2237f1afce363480
