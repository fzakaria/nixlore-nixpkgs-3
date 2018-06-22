From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 22 Jun 2018 11:13:41 +0000
Message-ID: <41723.c399408335@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399408335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting the packages gets us rid of python (50M) for free. More drastic modifications (`udisksMinimal`) got it down to 126M, but I am not sure we want that, it makes the expressions pretty ugly and I am not sure which functionality can we remove safely.

We could use `udisks1` in the installer but it unsupported and might be insecure.

Alternately, we could switch to a lighter solution on the installer, for  example `pmount` (already packaged) or [`usbmount`](https://github.com/rbrito/usbmount).
