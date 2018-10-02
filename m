From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Tue, 02 Oct 2018 09:01:53 +0000
Message-ID: <46112.c426201412@nixpkgs.nixlore.dev>
In-Reply-To: <46112@nixpkgs.nixlore.dev>
References: <46112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112#issuecomment-426201412
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#nixos 2018-10-01 @zimbatm @grahamc 

    2018-10-01 15:52:02	 *	zimbatm looking at the PR
    2018-10-01 16:06:47	siers	zimbatm, do you think it has a chance of getting merged?
    2018-10-01 16:30:55	zimbatm	siers: it's a bit difficult to answer
    2018-10-01 16:31:13	zimbatm	I think it would be very useful to have it builtin
    2018-10-01 16:31:42	zimbatm	siers: it probably belongs in the lib/ folder
    2018-10-01 16:32:37	siers	zimbatm, I can change that. What about the README? Is it necessasry?
    2018-10-01 16:32:44	zimbatm	siers: one of the concern would be if this started to be used a lot in nixpkgs as it does too much at evaluation time
    2018-10-01 16:33:06	zimbatm	and lib/ is only really a support for nixpkgs
    2018-10-01 16:33:23	zimbatm	(unfolding my thought process)
    2018-10-01 16:33:57	zimbatm	so I guess having it in build-support would be a signal that it's not meant to be used in nixpkgs directly
    2018-10-01 16:34:10	siers	zimbatm, I think it's more for developers and I that's why I didn't put it in lib/. I merely intended it to be more easily accessible.
    2018-10-01 16:34:31	zimbatm	the other concern is that it will be harder for you to update it
    2018-10-01 16:34:49	zimbatm	you did a lot of good work, it would be a shame if it was lost
    2018-10-01 16:35:14	siers	I intended it as a package, but then I couldn't just fetchgit, because you shouldn't import from derivations, so I had to inline all of it.
    2018-10-01 16:35:17	zimbatm	yarn2nix that was imported above has this issue, we imported it in nixpkgs but not it's still evolving in the main repo
    2018-10-01 16:35:41	zimbatm	yeah
    2018-10-01 16:35:52	zimbatm	same issue with yarn2nix
    2018-10-01 16:36:07	siers	As long as it does the same thing, I don't think updates would happen too often.
    2018-10-01 16:36:31	zimbatm	I think your project should be relatively stable compared to yarn2nix
    2018-10-01 16:36:39	zimbatm	so all future development could happen in nixpkgs
    2018-10-01 16:37:45	siers	easily
    2018-10-01 16:37:56	zimbatm	regarding the README, the best thing to do would be to convert it to the manual
    2018-10-01 16:38:24	zimbatm	so move the usage bit to the manual and trim the existing README to testing instructions
    2018-10-01 16:38:49	zimbatm	is there any way the tests could be plugged into the rest of the tests?
    2018-10-01 16:39:07	siers	Sure, I checked out the tests.
    2018-10-01 16:39:55	siers	The nixpkgs tests, that is. Do they spawn a VM for each test? I'm a little concerned about that because VM would probably take longer to spawn than the test time.
    2018-10-01 16:41:08	siers	Yeah, I can write instructions for the manual also. I was trying to hint at that and asked about it in the issue, but I didn't get a clear answer. 
    2018-10-01 16:41:10	zimbatm	only the NixOS tests are spawning VMs
    2018-10-01 16:41:19	zimbatm	the others are running the tests in a derivation
    2018-10-01 16:42:04	siers	pkgs/test/ ?
    2018-10-01 16:42:10	zimbatm	ask gchristensen, he is the master of manuals :)
    2018-10-01 16:42:15	zimbatm	+
    2018-10-01 16:42:45	gchristensen	which nixpkgs tests?
    2018-10-01 16:42:55	siers	only 27 files there, is that the right directory?
    2018-10-01 16:43:19	siers	gchristensen, I would like to get this merged. https://github.com/NixOS/nixpkgs/pull/46112 I have tests for it, but I haven't included them yet.
    2018-10-01 16:43:21	gchristensen	I didn't know we had nixpkgs tests :o
    2018-10-01 16:43:50	zimbatm	gchristensen: we need that bit moved to the manual: https://github.com/NixOS/nixpkgs/pull/46112/files#diff-7d5b9f9c177be63d2b0b9b46ef3ac0fb
    2018-10-01 16:44:12	zimbatm	siers: your package is a bit special, most of them are derivations that have check phases
    2018-10-01 16:44:12	gchristensen	oh man
    2018-10-01 16:44:39	zimbatm	your is closer to lib/tests
    2018-10-01 16:44:50	zimbatm	so pkgs/tests is quite thin but it would fit there
    2018-10-01 16:46:33	siers	Okay, I'll take a look at the tests and manuals when I'm not at work.
    2018-10-01 16:48:29	gchristensen	siers: so ideally the .md would be rewritten in docbook (see: https://docbook.rocks), and added to nixpkgs/doc/functions.xml if you need help with that conversion, I'm happy to help*
