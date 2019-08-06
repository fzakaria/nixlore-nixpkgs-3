From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 09:44:13 +0000
Message-ID: <65690.c518595745@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518595745
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is known issue. Each container is a separate NixOS evaluation.

There are two ways to move forward: 1) make NixOS evaluation less costly or 2) allow "multiple-configurations" evaluations.

1. This should be achieved by rewriting module system in a lower-level language, reducing number of modules in `modules-list.nix` or making most modules "lazy" (until we have `services.service.enable = true;` we should ignore these options and modules).

2. Multiple-configuration thing is to rewrite module system in a way, so that it can produce several configurations from one evaluation. This requires substantial changes to module system.

The most realistic way to fix your issue is to manage containers imperatively, not declaratively. If you know the differences between containers, you can apply those ad-hoc in imperative way, by copy-paste-apply, without NixOS evaluations for subsequent containers. This breaks good NixOS features, unfortunately.
