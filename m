From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avahi not publishing (.local) hostname anymore
Date: Thu, 30 Jun 2016 18:33:14 +0000
Message-ID: <16625.c229748795@nixpkgs.nixlore.dev>
In-Reply-To: <16625@nixpkgs.nixlore.dev>
References: <16625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16625#issuecomment-229748795
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now I see the very end of the error message: "ailed to add service [...]: Not permitted". So I guess it's not a bug, just a misconfiguration on my part (adding a few "services.avahi.publish.\* = enable" fixed it).

I wonder why avahi now thinks there is an existing mDNS stack running though...
