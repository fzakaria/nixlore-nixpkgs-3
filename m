From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 14:49:30 +0000
Message-ID: <80724.rc382621712@nixpkgs.nixlore.dev>
In-Reply-To: <80724.patch.6afe6ad2931d@nixpkgs.nixlore.dev>
References: <80724@nixpkgs.nixlore.dev> <80724.patch.6afe6ad2931d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724#discussion_r382621712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -588,13 +588,14 @@ int main(int argc, char ** argv)
> [...]
> 
>      struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
>      {
>          using nix::LegacyArgs::LegacyArgs;
>      };
> 
> -    MyArgs myArgs(nix::baseNameOf(argv[0]), [&](Strings::iterator & arg, const Strings::iterator & end) {
> +    MyArgs myArgs(pname.data(), [&](Strings::iterator & arg, const Strings::iterator & end) {

Perhaps making `nix::LegacyArgs::LegacyArgs` accept `std::string_view` is a cleaner idea.
