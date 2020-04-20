From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhab: init at 2.5.9 and NixOS module [WIP]
Date: Mon, 20 Apr 2020 22:27:58 +0000
Message-ID: <63814.c616844686@nixpkgs.nixlore.dev>
In-Reply-To: <63814@nixpkgs.nixlore.dev>
References: <63814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63814#issuecomment-616844686
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much when it comes to java or openhab, so this may be a problem with my config...
When attempting to communicate with a certain ZWave thing, openhab produces the following error:
```
Apr 20 21:03:14 hostname openhab[6853]: [mmandclass.ZWaveSecurityCommandClass] - NODE 4: Error building derived keys {}
Apr 20 21:03:14 hostname openhab[6853]: java.security.NoSuchAlgorithmException: Cannot find any provider supporting AES/ECB/NoPadding
Apr 20 21:03:14 hostname openhab[6853]:         at javax.crypto.Cipher.getInstance(Cipher.java:539) ~[?:1.8.0_242]
Apr 20 21:03:14 hostname openhab[6853]:         at org.openhab.binding.zwave.internal.protocol.commandclass.ZWaveSecurityCommandClass.setupNetworkKey(ZWaveSecurityCommandClass.java:464) [bundleFile:?]
Apr 20 21:03:14 hostname openhab[6853]:         at org.openhab.binding.zwave.internal.protocol.commandclass.ZWaveSecurityCommandClass.setNetworkKey(ZWaveSecurityCommandClass.java:418) [bundleFile:?]
Apr 20 21:03:14 hostname openhab[6853]:         at org.openhab.binding.zwave.internal.protocol.ZWaveController$ZWaveInitNodeThread.run(ZWaveController.java:450) [bundleFile:?]
```
After reading your comment about missing crypto providers in openjdk, and seeing various references to openjdk not shipping with a JCE implementation, I was ready to write it off as unsupported with openjdk. However, I tried calling the same java function on its own, outside of openhab, and it appears to work:
```
> nix-shell -p openjdk8 --run "jrunscript -e 'print (javax.crypto.Cipher.getInstance(\"AES/ECB/NoPadding\"));'"
javax.crypto.Cipher@4722ef0c
```
As far as I can tell, they're both using the same openjdk8, but one of them can't find its crypto provider.
