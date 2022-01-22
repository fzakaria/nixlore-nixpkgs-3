From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp does not work with cmake's find_package()
Date: Sat, 22 Jan 2022 18:38:16 +0000
Message-ID: <70075.c1019331039@nixpkgs.nixlore.dev>
In-Reply-To: <70075@nixpkgs.nixlore.dev>
References: <70075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70075#issuecomment-1019331039
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like https://github.com/NixOS/nixpkgs/commit/ff3f5bb60c7f27c45832ae73eeacce931f77b625#diff-bb198faaa0e40668ef72c8354e3e431dfd37426d45229c6f3c6fa3174652d570 removes the code in `cmake-dirs.patch` that deals with this.

Partially rolling back this change appears as though it might solve the problem.
