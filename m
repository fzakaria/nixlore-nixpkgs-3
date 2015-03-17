From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove unnecessary uses of static ids
Date: Tue, 17 Mar 2015 16:46:44 +0000
Message-ID: <6843.c82470039@nixpkgs.nixlore.dev>
In-Reply-To: <6843@nixpkgs.nixlore.dev>
References: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843#issuecomment-82470039
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the problem is not only if you move data between systems.

Since usernames may get reassigned new `uids`, and since removing a service from `configuration.nix` does not remove any potential on-disk data that the service wrote, then using dynamically-assigned `uids` may cause permission denied errors as long as a service writes _any_ data to disk (even if that data never gets copied to another system).
