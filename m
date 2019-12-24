From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 24 Dec 2019 17:05:55 +0000
Message-ID: <76420.rc361201955@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#discussion_r361201955
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/disable-auto-update.patch b/pkgs/development/compilers/flutter/disable-auto-update.patch
> @@ -0,0 +1,95 @@
> [...]
> ++      //       'Failed to retrieve Flutter tool dependencies: ${e.message}.\n'
> ++      //       'If you\'re in China, please see this page: '
> ++      //       'https://flutter.dev/community/china',
> ++      //       emphasis: true,
> ++      //     );
> ++      //   }
> ++      //   rethrow;
> ++      // }

This is removed because we have an issue with missing dependency.
To fix this, I need to simulate the precache command and download all dependencies by "hand".

We can add optional caching. e.g --no-android, --no-ios, etc...
