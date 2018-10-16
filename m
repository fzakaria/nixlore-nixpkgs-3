From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Tue, 16 Oct 2018 07:59:34 +0000
Message-ID: <36262.c430139660@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-430139660
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using NixOS and Azure during some months this year.

I have some scripts to automate building the image and uploading it to storage as a usable Managed Disk (including creating accounts if they don't exist, etc, etc). It's meant to be "easy". https://github.com/colemickens/nixcfg/tree/master/utils/azure/vhd

Most of the scripts is just orchestrating the build/boot of an Azure machine. Actually building the VHD is basically just a single nix-build call.

The Agent version 2.0 is deprecated. There's a newer version but I don't know enough about packaging and NixOS to really take a crack at it. The old version probably works? In my opinion there's a limited amount of usefulness of the agent under NixOS anyway.
