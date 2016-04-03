From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 17:08:03 +0000
Message-ID: <14417.c205010638@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205010638
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From another look (brief, though) those variables can be actually useful to have GTK3_ variants:
> 
> ```
> GTK_IM_MODULE_FILE
> GTK_THEME
> GTK_DATA_PREFIX
> GTK_PATH
> GTK_IM_MODULE
> ```
> 
> Notice that I haven't included GTK_EXE_PREFIX because it's visible in the patch that GTK uses it with /gtk-3.0 postfix, so it should be fine even when co-used with GTK2. Maybe I'm missing something, though.

I think the problem with GTK_EXE_PREFIX as things stand now is that it _must_ be shared with GTK 2. I would prefer to have separate variables; in worst-case scenario, they always take the same value. Otherwise, I agree with you list of variables that need separate prefixes. Thanks for looking into this!
