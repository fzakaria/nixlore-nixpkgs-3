From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi-0.8.19 SASL auth unable to locate certificate
Date: Mon, 04 Jul 2016 20:57:38 +0000
Message-ID: <16651.c230353370@nixpkgs.nixlore.dev>
In-Reply-To: <16651@nixpkgs.nixlore.dev>
References: <16651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16651#issuecomment-230353370
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to reproduce it.

```
[13:54]            --- | Server: Looking up host chat.freenode.net
[13:54]            --- | Connecting to chat.freenode.net (185.30.166.37) on port 6697
[13:54]            --- | Server: Connection to chat.freenode.net established
[13:54]            --- | Server: [verne.freenode.net] *** Looking up your hostname...
[13:54]            --- | Server: [verne.freenode.net] *** Checking Ident
[13:54]            --- | Server: [verne.freenode.net] *** Found your hostname
[13:54]            --- | Server: [verne.freenode.net] *** No Ident response
[13:54]            --- | Server: vrtra!rahul@c-50-186-62-101.hsd1.or.comcast.net vrtra You are now logged in as vrtra.
[13:54] SASL authentication succeeded
[13:54]            --- | Server: Welcome to the freenode Internet Relay Chat Network vrtra
[13:54]            --- | Server: Your host is verne.freenode.net[185.30.166.37/6697], running version ircd-seven-1.1.3
[13:54]            --- | Server: This server was created Wed Jun 10 2015 at 11:49:56 UTC
[13:54]            --- | Server: verne.freenode.net ircd-seven-1.1.3 DOQRSZaghilopswz CFILMPQSbcefgijklmnopqrstvz bkloveqjfI
[13:54]            --- | Server: CHANTYPES=# EXCEPTS INVEX CHANMODES=eIbq,k,flj,CFLMPQScgimnprstz CHANLIMIT=#:120 PREFIX=(ov)@+ MAXLIST=bqeI:100 MODES=4 NETWORK=freenode KNOCK STATUSMSG=@+ CALLERID=g are supported by this server
[13:54]            --- | Server: CASEMAPPING=rfc1459 CHARSET=ascii NICKLEN=16 CHANNELLEN=50 TOPICLEN=390 ETRACE CPRIVMSG CNOTICE DEAF=D MONITOR=100 FNC TARGMAX=NAMES:1,LIST:1,KICK:1,WHOIS:1,PRIVMSG:4,NOTICE:4,ACCEPT:,MONITOR: are 
          supported by this server

```

This is my `irssi` version, and the linked libs. Do they look similar to yours?

```

| irssi --version 
irssi 0.8.19 (20160323 0008)
| ldd =irssi     
        linux-vdso.so.1 (0x00007ffd53168000)
        libperl.so => /nix/store/414wrbg9yfa51yj1pc2i05srh3xp0mm3-perl-5.22.2/lib/perl5/5.22.2/x86_64-linux-thread-multi/CORE/libperl.so (0x00007f6388db3000)
        libgmodule-2.0.so.0 => /nix/store/nki5m34crppfvzcm71my04vhh3z8x76k-glib-2.48.1/lib/libgmodule-2.0.so.0 (0x00007f6388bb0000)
        libdl.so.2 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libdl.so.2 (0x00007f63889ac000)
        libglib-2.0.so.0 => /nix/store/nki5m34crppfvzcm71my04vhh3z8x76k-glib-2.48.1/lib/libglib-2.0.so.0 (0x00007f638869e000)
        libpcre.so.1 => /nix/store/w19fpfdx3kf6q19advyp4i9xl5w8h8pv-pcre-8.38/lib/libpcre.so.1 (0x00007f6388430000)
        libpthread.so.0 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libpthread.so.0 (0x00007f6388213000)
        libssl.so.1.0.0 => /nix/store/v9mq9iv2sg017r7i0fpw8qlifvlpvlks-openssl-1.0.2h/lib/libssl.so.1.0.0 (0x00007f6387fa2000)
        libcrypto.so.1.0.0 => /nix/store/v9mq9iv2sg017r7i0fpw8qlifvlpvlks-openssl-1.0.2h/lib/libcrypto.so.1.0.0 (0x00007f6387b50000)
        libncursesw.so.5 => /nix/store/rgvq65vi785dhqkhb5w4frs2d365589k-ncurses-5.9/lib/libncursesw.so.5 (0x00007f63878ea000)
        libc.so.6 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libc.so.6 (0x00007f6387549000)
        libnsl.so.1 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libnsl.so.1 (0x00007f6387331000)
        libm.so.6 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libm.so.6 (0x00007f638702c000)
        libcrypt.so.1 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libcrypt.so.1 (0x00007f6386df1000)
        libutil.so.1 => /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/libutil.so.1 (0x00007f6386bee000)
        /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/ld-linux-x86-64.so.2 (0x00007f6389197000)

```
