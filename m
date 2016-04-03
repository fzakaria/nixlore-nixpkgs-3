From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 16:52:08 +0000
Message-ID: <14417.c205009061@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205009061
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericbmerritt Thanks! Let's see what upstream thinks.

From another look (brief, though) those variables can be actually useful to have GTK3_ variants:
- GTK_IM_MODULE_FILE
- GTK_THEME
- GTK_DATA_PREFIX
- GTK_PATH
- GTK_IM_MODULE

Notice that I haven't included `GTK_EXE_PREFIX` because it's visible in the patch that GTK uses it with `/gtk-3.0` postfix, so it should be fine even when co-used with GTK2. Maybe I'm missing something, though.

Others are not really important and/or mostly for debugging, I think.

Notice that I don't have any knowledge on GTK topics and this is just me reading the patch and concluding what a variable does from its name!
