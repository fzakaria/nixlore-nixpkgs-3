From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: init
Date: Wed, 02 May 2018 07:31:07 +0000
Message-ID: <39767.c385889055@nixpkgs.nixlore.dev>
In-Reply-To: <39767@nixpkgs.nixlore.dev>
References: <39767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39767#issuecomment-385889055
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running this with ```serviceConfig.DynamicUser = true;```? With the capabilities you shouldn't have to run as root. If you set that, you can also get rid of a few of the other bits as they are implied by DynamicUser == true (PrivateTmp, ProtectSystem, etc).
