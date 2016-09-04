From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Made kernel config more customisable
Date: Sun, 04 Sep 2016 12:02:42 +0000
Message-ID: <18058.c244599463@nixpkgs.nixlore.dev>
In-Reply-To: <18058@nixpkgs.nixlore.dev>
References: <18058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18058#issuecomment-244599463
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem a good idea, since this now allows building a kernel which won't actually boot NixOS since the core userspace will freak out (e.g. if DEVTMPFS is missing). Would be better to group the options to "you really really need this" parts and optional parts and allow disabling some of the groups, or just have a way to totally ignore `common-config.nix` (maybe the `configFile` option to kernel already does that?).
