From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Wed, 10 Jun 2020 11:22:10 +0000
Message-ID: <88946.c641937341@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-641937341
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I've fixed this PR so that the kernels you mentioned in https://github.com/NixOS/nixpkgs/pull/88946#pullrequestreview-426896106 now build without failure in `staging-next`.

Kernel 5.6 was already building fine, but kernels 4.4 and 4.14 were not. They needed some fixes to the `NF_TABLES_*` options, because they wouldn't accept `yes` as an answer, they would only allow those options to build as modules.

Those options changed from being tristate to booleans in kernel 4.17, so that's what I put as version constraints.
