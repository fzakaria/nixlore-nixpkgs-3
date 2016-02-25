From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 20:40:40 +0000
Message-ID: <13447.c188974158@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188974158
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think not for `mdadm-last-resort` -- from its look it should be used in initrd (when you have systemd in it). Other ones -- should be no problem. BTW, I've always thought that we can't just use systemd units installed with the package because of additional handling in NixOS (`Environment`, enabling the unit and so on) -- can we?
