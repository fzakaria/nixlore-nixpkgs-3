From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable - luks ssh unlock bug
Date: Thu, 11 Oct 2018 21:35:44 +0000
Message-ID: <47529.c429127096@nixpkgs.nixlore.dev>
In-Reply-To: <47529@nixpkgs.nixlore.dev>
References: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529#issuecomment-429127096
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I right to assume that the bulk of the problem (the loss of device name) is solved by #48229?

> The way `cryptsetup-askpass` is currently designed, there is no way for it to know whether a passphrase was correct. It waits for the main unlock script to request a passphrase, and when it receives a passphrase from the user it writes it to a ramfs file which is read by the main unlock script (after a delay of up to 1 second). It then loops and waits for another password to be requested. If no password is requested after 10 seconds, it exits. That accounts for the last line of the 18.09beta output, although in your case dropbear was killed before the wait timed out.

Correct.

> If the password was incorrect the first time, you will get another password prompt for the same device, but no explicit notification that the first passphrase was incorrect. There is also the edge case where verifying the passphrase could take more than 10 seconds (e.g. due to a large number of hash iterations), in which case it would time out and you would have to reconnect to enter the passphrase again.

Correct.

> I think this is mainly a UX issue, as it is not clear what is happening unless you have looked at the code. Not having explicit confirmation of a correct or incorrect passphrase is confusing, and the message `Waiting 10 seconds for LUKS to request a passphrase...........` makes it sound like something went wrong.

Yeah, I guess I can just make the decryptor process in init to supply feedback to `cryptsetup-askpass` for a better UX there. Will do.

> Another UX issue: after entering an incorrect passphrase, `wait_target` prints `- success` when it receives another passphrase

Well, it is a "waiting success", not a "cryptsetup success". But I agree it might be a bit confusing without reading the source.
