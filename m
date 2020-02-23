From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 10:54:37 +0000
Message-ID: <80871.c590055848@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590055848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduce the boot time issue on `20.03` too. 

On a `19.09` I have the following output for `rngd` (reversed journalctl output) :

```
-- Reboot --
févr. 22 23:08:33 ely-lenovo rngd[660]: [jitter]: Closing thread 3
févr. 22 23:08:33 ely-lenovo rngd[660]: [jitter]: Closing thread 2
févr. 22 23:08:33 ely-lenovo rngd[660]: [jitter]: Closing thread 1
févr. 22 23:08:33 ely-lenovo rngd[660]: [jitter]: Closing thread 0
févr. 22 23:08:33 ely-lenovo rngd[660]: [jitter]: Shutting down
févr. 22 23:08:33 ely-lenovo rngd[660]: [rdrand]: Shutting down
févr. 22 23:08:33 ely-lenovo rngd[660]: [hwrng ]: Shutting down
févr. 22 12:32:49 ely-lenovo rngd[660]: [pkcs11]: Initialization Failed
févr. 22 12:32:49 ely-lenovo rngd[660]: [pkcs11]: No pkcs11 slots available
févr. 22 12:32:49 ely-lenovo rngd[660]: [jitter]: Initialized
févr. 22 12:32:49 ely-lenovo rngd[660]: [jitter]: Enabling JITTER rng support
févr. 22 12:32:49 ely-lenovo rngd[660]: [jitter]: Unable to obtain AES key, disabling AES in JITTER source
févr. 22 12:32:49 ely-lenovo rngd[660]: [jitter]: Initializing AES buffer
févr. 22 12:32:49 ely-lenovo rngd[660]: [rdrand]: Initialized
févr. 22 12:32:49 ely-lenovo rngd[660]: [rdrand]: Enabling RDSEED rng support
févr. 22 12:32:49 ely-lenovo rngd[660]: [hwrng ]: Initialized
févr. 22 12:32:49 ely-lenovo rngd[660]: Initializing available sources
févr. 22 12:32:49 ely-lenovo systemd[1]: Started Hardware RNG Entropy Gatherer Daemon.
```

On `20.03` I have the following output (also reversed journalctl log) :

```
-- Reboot --
févr. 23 00:02:53 ely-lenovo rngd[665]: [pkcs11]: Initialization Failed
févr. 23 00:02:53 ely-lenovo rngd[665]: [pkcs11]: No pkcs11 slots available
févr. 23 00:02:53 ely-lenovo rngd[665]: [jitter]: Initialized
févr. 23 00:02:53 ely-lenovo rngd[665]: [jitter]: Enabling JITTER rng support
févr. 23 00:02:53 ely-lenovo rngd[665]: [jitter]: Unable to obtain AES key, disabling AES in JITTER source
févr. 23 00:02:53 ely-lenovo rngd[665]: [jitter]: Initializing AES buffer
févr. 23 00:02:53 ely-lenovo rngd[665]: [rdrand]: Initialized
févr. 23 00:02:53 ely-lenovo rngd[665]: [rdrand]: Enabling RDSEED rng support
févr. 23 00:02:53 ely-lenovo rngd[665]: [hwrng ]: Initialized
févr. 23 00:02:53 ely-lenovo rngd[665]: Initializing available sources
févr. 23 00:02:53 ely-lenovo systemd[1]: Started Hardware RNG Entropy Gatherer Daemon.
```

I have the feeling that the `rngd` daemon is not behaving properly and is causing bootup/shutdowns to be stuck while waiting it.
