From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Mon, 11 Mar 2019 19:53:04 +0000
Message-ID: <57120.c471696641@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471696641
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I want to bring up the issue that Nix doesn't use the official SDK from Apple again.

In https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457731207 you mentioned that the reasoning behind that is that you don't want users to have to accept the XCode agreement.
I want to list some arguments against that.

1) I am not a lawyer but to me it seems that by downloading any part of the official SDK I already fall into the license agreement. It's stated right at the beginning of https://www.apple.com/legal/sla/docs/xcode.pdf -> _OR BY
DOWNLOADING, USING OR COPYING ANY PART OF THIS APPLE SOFTWARE_
If you are patching up cctools-port or any headers distributed via Nix by looking at the code of the official SDK you are already introducing the need for all users to agree to the license.

2) It's not possible to create a system which is 100% compatible with the official SDK without looking at their sources. If you are not compatible, all the software you are distributing will have problems. This issue and the problem in https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457731207 are for sure not even the tip of the iceberg.

If you ever want to have a production ready Nix distribution on macOS I see no other way than to go with the official sources.
I only maintain dlang packages here on Nix but I really don't want to lose valuable time by figuring out those kind of bugs. It's a waste of time and I fail to see any reasoning for the status quo.
