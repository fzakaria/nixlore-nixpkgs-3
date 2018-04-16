From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03]: rustc fails to compile
Date: Mon, 16 Apr 2018 05:33:05 +0000
Message-ID: <38834.c381484357@nixpkgs.nixlore.dev>
In-Reply-To: <38834@nixpkgs.nixlore.dev>
References: <38834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38834#issuecomment-381484357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NAILED IT!
I had a custom wine configuration and I assume it was causing the same problem that this pull #38308 was having.
Making sure gstreamer is NOT enabled in the wine override makes everything work again.
A WINE issue should probably be opened up about that.
