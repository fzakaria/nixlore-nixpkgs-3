From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-sendto 3.8.6 fails to build on NixOS
Date: Fri, 05 Jan 2018 23:36:07 +0000
Message-ID: <33458.c355694298@nixpkgs.nixlore.dev>
In-Reply-To: <33458@nixpkgs.nixlore.dev>
References: <33458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33458#issuecomment-355694298
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bisect from `channels/nixos-unstable` (f59a0f7f1a6d968e0e05bd7d3188f32f17eb226f) to 83110ac0be3eb0d58f1b9f8cd61a3186df5d8151 with `nix-build -A gnome3.nautilus-sendto` (first manual and then scripted to make sure). First bad commit seems to be 4d2b7638173afb4c0f0c12a43654bcff5c9500ab, which is the merge commit of #26805.

cc @Ericson2314 in case he knows of an obvious fix :)
