From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 05:21:42 +0000
Message-ID: <2821.c45976860@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45976860
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes forever to change ownership on a large homedir... And this also
means nfs no longer works for sharing a homedir...
All for pretty little gain...
On Jun 13, 2014 6:05 AM, "Mathnerd314" notifications@github.com wrote:

> So, we should generate the UID's somehow. I don't really like hashing.
> According to this blog post
> http://blogs.msdn.com/b/ericlippert/archive/2010/03/22/socks-birthdays-and-hash-collisions.aspx,
> with 100 usernames there's around a 1e-6 chance of hash collision. I guess
> that's OK on a single system, but since this is NixOS-wide I don't think
> it'll work (people generally choose unique usernames, as soon as NixOS gets
> near a million users, one of them is going to collide with "root" or "smbd"
> or something). In general, any static method of generation has problems; it
> has to be super-global ("everything is special!"), assigning UID's to not
> only the programs you use but also any programs you might ever think of
> using. Considering IP addresses, which are 32 bits as well and running low,
> this method leads to problems. config/ids.nix is already getting out of
> hand. I'm sure it could work somehow (the internet works, somehow...), but
> I don't like it.
> 
> To see why, let's take root, which currently is hard-coded in the kernel
> to UID 0. A hacker comes along and figures out a bug in setuid that lets
> him set it to anything; he sets it to 0, boom! System pwned. Any other
> privileged service with a fixed UID has similar problems. Suppose instead
> that we added a /proc entry for root's UID, and generated every uid
> completely randomly ("nothing is special!"). Now a hacker has to do two
> things to pwn our system: hack setuid, _and_ determine which uid is root.
> If we run our webserver in a chroot with limited/no access to /proc or the
> passwd service, his life is suddenly a lot harder.
> 
> Randomness is a slightly weaker guarantee than purity, but still pretty
> strong. Instead of the guarantee that if a system ever activated
> successfully then it will do so again, as purity ensures, randomness
> ensures that, if a system successfully activated the configuration, it's
> "almost certain" to activate again. In the case of UID's, the probability
> of it activating again by chance alone (because a UID is shared across
> runs) is less than 1/2^32. That's also the chance of 2 users colliding in a
> hash, but in this case it's localized in space and time - it's only two
> successive runs on the same machine that might collide, not all users over
> all time. The entropy "compartmentalizes" the mutability away, so it is
> distinct from the functioning of the system. The only meaningful operation
> on UID's is comparison for equality, and randomness can enforce
> distinctness easily while scaling to all 2^32 possible users using an O(n)
> random shuffle algorithm, which hashing does not and can not provide.
> 
> In terms of implementation, I'm guessing patching the kernel to not
> hard-code root might take a while, so for the time being we can just
> special-case it, like /bin/sh is/was special-cased. Binary-level
> compatibility can be achieved by wrapping programs in user namespaces
> http://lwn.net/Articles/532593/. Other than that, it's just changing
> the activation script to generate UID's randomly, write the right passwd
> file, and chown the proper entries. There might be bugs where someone
> reboots and suddenly can't log in to /home/whatever because it's owned by a
> different UID that doesn't exist anymore, similar to what someone reported with
> lightdm http://comments.gmane.org/gmane.linux.distributions.nixos/12234.
> But that will be a persistent, >99.999%-reproducible bug, and thus easy to
> fix by correctly propagating UID's during activation. From a quick grep, it
> looks like most activation scripts do stuff by username anywa ys. On the
> other hand, there will be no need at all for UID assignment. We could also
> extend this to randomizing other things, e.g. directories like
> /var/setuid-wrappers, but that can come later.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45973984.
