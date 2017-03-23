From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build all kernel modules for ARM and Aarch64
Date: Thu, 23 Mar 2017 09:52:38 +0000
Message-ID: <24229.c288668615@nixpkgs.nixlore.dev>
In-Reply-To: <24229@nixpkgs.nixlore.dev>
References: <24229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24229#issuecomment-288668615
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a supplementary flag to "auto modules". Currently if you have auto modules enabled all configuration options that have `m` alternative are selected as such, regardless of what the default configuration says. For example, if `archv7_multiplatform_defconfig` hsa `CONFIG_FOO=y` but we can set it to `m` it will be overridden. With "prefer builtin" if something has been set as `y` it will stay so.
