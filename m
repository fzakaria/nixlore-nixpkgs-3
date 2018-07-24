From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Tue, 24 Jul 2018 00:13:54 +0000
Message-ID: <43616.c407239170@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-407239170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to use it? I have the helper set

```ShellSession
$ git config --system --get credential.helper
libsecret
```

but `git send-email` still uses `$SSH_ASKPASS` for prompt.

So does

```fish
echo "protocol=https
host=example.com
path=foo.git
" | git credential fill
```

and neither action seems to add the key to secret agent.

Edit: Hmm, it is only added to keyring after `git credential approve`. Not sure why the ugly `$SSH_ASKPASS` propmt it is used though.
