From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 26 Apr 2018 23:56:27 +0000
Message-ID: <39580.c384823051@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-384823051
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats the interaction with default values in a package expresson? For instance, what happens if the global option withGTK=false but the qemu expression has withGTK ? true ? IMO defaults in the package should have priority over global option defaults but I'm not sure your implementation does that.

So the global default will always be used. In fact it probably makes sense to not even provide a package default for any of the listed configss. Right now very few packages are using a "with*" so hopefully it will not lead to anything unexpected.
