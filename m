From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer/tools: Avoid duplicate LUKS device entries in hw config
Date: Tue, 22 Jan 2019 10:03:22 +0000
Message-ID: <54339.c456341069@nixpkgs.nixlore.dev>
In-Reply-To: <54339@nixpkgs.nixlore.dev>
References: <54339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54339#issuecomment-456341069
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A LUKS device can have multiple FS inside.

Yes.

> Are those different mount points? 

Yes.

> Currently I see you're checking if there's a duplicate entry, for the whole LUKS device. If there are multiple mount points inside the LUKS device, they should be iterated over and added to the config. Is that happening?

Yes, that is happening. We just need to avoid multiple entries for a LUKS device (device mapper name).
