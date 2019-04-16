From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: clear GDK_PIXBUF_MODULE_FILE
Date: Tue, 16 Apr 2019 12:28:40 +0000
Message-ID: <59665.c483638532@nixpkgs.nixlore.dev>
In-Reply-To: <59665@nixpkgs.nixlore.dev>
References: <59665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59665#issuecomment-483638532
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the default environment (which resets are a part of) is applied before applying the «app context», which includes command line arguments. 

https://github.com/flatpak/flatpak/blob/2bfa0060b089a20de5fbf18d018f8f1b108d2480/common/flatpak-run.c#L3236-L3258
