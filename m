From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Thu, 11 Oct 2018 13:07:06 +0000
Message-ID: <48204.c428947979@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204#issuecomment-428947979
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji @fpletz It would allow for users to capture their own SSL/TLS encrypted traffic with tools like Wireshark.

I personally wanted to check how a website was getting its updates, so I opened up Firefox's element inspector (tab Network). The updates weren't showing up in there, so I was looking for a way to allow Wireshark traffic capture through SSL. Most of the suggestions were "Oh, just set this env variable, and you'll be able to decrypt the traffic". I tried this, and it didn't work. It wasn't immediately clear _why_, until I stumbled upon [the link mentioned in the PR](https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Key_Log_Format). I assumed that what was the case for Debian would also be the case for NixOS.

On the security risk side: there _is_ a potential attack, but to exploit it, an attacker has to be able to:

 * Set arbitrary enviornment variables 
 * Read a file the firefox process can write
 * Intercept traffic

It's possible, but if those conditions are met, you are already screwed I'd say. Furthermore, the official Firefox binaries also include this option.

If this is still not wanted, I also see another course of action: give a warning when starting Firefox with the SSLKEYLOGFILE variable set, and have another Firefox package (`nixpkgs.firefoxSslKeyLog`) that has this option enabled.

P.S. Good question though, glad it is asked rather than blindly merged.
