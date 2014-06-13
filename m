From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 15:54:39 +0000
Message-ID: <2821.c46028064@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46028064
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Well, NFSv3 security [sucks](http://www.tldp.org/HOWTO/NFS-HOWTO/security.html)...  to let the UID model match, it looks like you should use all_squash and map anonuid/anongid to the owner of your homedir. NFSv4 changes the wire format to pass usernames and do actual user authentication, so there UID mapping should work (using idmapd), although apparently RPC [is still insecure](http://dfusion.com.au/wiki/tiki-index.php?page=Why+NFSv4+UID+mapping+breaks+with+AUTH_UNIX) so I guess you have to use all_squash there too unless you set up Kerberos. But you do gain declarativeness, which IMO is nontrivial; if you don't want that, why are you using NixOS instead of e.g. Debian?
@rickynils For everything you list, e.g. offline filesystem, sizable SAN, etc., the same exact problem exists whether or not the UID's are "user"-configured or not - if they change, then things break. As I said before, configuring the uid's might work, but only if NixOS takes on responsibilities like IANA and assigns _every single username ever_ a fixed number. Otherwise, two configurations assign the same UID to two different usernames, then you try to change from one configuration to the other, and everything breaks. Say you have a thumb drive with an ext4 filesystem on it, and you move it between two machines. Without an IANA-like centralized registry, the UID's will be different in some cases and overlap badly in other cases. Random UID's ensure that they's almost always different, which IMO is a lot better than usually-different-but-in-some-unfortunate-cases-the-same.
I agree the proper solution is to store something in the filesystem, e.g. a UID<->user mapping. That lets us pick both random activation-time UID's and random filesystem-user-creation-time UID's, and gives us various options on how to handle nonexistent users, privileged users, or nonexistent UID-maps. The function stubs for the translation are already in the kernel, although they're no-ops currently, so the only hard part is figuring out how to make the filesystem store the mapping. I'm uncertain as to how long a patch like that would take, but definitely longer than a NixOS patch.
Until that's written, I suggest a flag `alwaysUseRandomUIDs` which when `false` preserves existing UID's and assigns new ones randomly and when `true` assigns everything randomly on every activation. Setting it to `false` doesn't ensure that the add user->remove user->re-add user case is bug-free, like setting it to `true` would, but the `false` users would still benefit from fixing the bugs found in the `true` case.
Running everything as root is indeed a possibility to look into, but I doubt that containers have enough flexibility or security-testing yet to match the uid/gid model, although maybe chroot + capabilities + UserNS will work. If it does, there's no reason to use uid's at all, or rather every file/directory will have uid 0 (processes can also have uid 0, or we can wrap and remap it to uid 1).
