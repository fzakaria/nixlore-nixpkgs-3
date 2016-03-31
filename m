From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfi: init at 2.1.11
Date: Thu, 31 Mar 2016 08:47:28 +0000
Message-ID: <14297.c203823966@nixpkgs.nixlore.dev>
In-Reply-To: <14297@nixpkgs.nixlore.dev>
References: <14297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14297#issuecomment-203823966
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I will break things up next time.

I will leave the mfi uid distinct from unifi since the services share nothing apart from their authors and the pattern of their deployment. I just wanted to make sure there wasn't some scarcity of uids or other policy of assigning them.

I've opened a couple tickets with Ubiquiti about the problems forcing me to use older versions of mongodb and jre. If this were an open source project, they could probably be easily fixed, but alas, it's not, and these devs do not seem too active/motivated to fix what appear to be very simple problems with newer versions of the deps.

The added maintenance cost should be negligible as this will be the only package to use the old deps. It does add clutter, however. As soon as they address these issues in a future release, I will remove the  legacy versions, but that could be a while.
