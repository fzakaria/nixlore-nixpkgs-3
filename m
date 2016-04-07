From: "astsmtl" <astsmtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Thu, 07 Apr 2016 17:41:00 +0000
Message-ID: <14417.c207020530@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207020530
X-GitHub-Login: astsmtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and broke pasystray. Backtrace shows that pasystray's  GTK+3 loads UIM plugin for _GTK+2_ and gets SIGABRT later. We need to test and fix upgrade path for GTK+3 apps before merging this.
