From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Sat, 27 Aug 2016 21:03:55 +0000
Message-ID: <18041.c242940756@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242940756
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do it like this:
- Start the service with strace from root, grep for "-1" (error) into a file;
- With service up like this, plug in the device;
- Observe that nothing has changed in XRandr;
- Stop the service and upload the log somewhere.

Proprietary software can be difficult to debug D: BTW, have you tried adding `modesetting`?
