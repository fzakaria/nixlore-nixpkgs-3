From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Tue, 12 Jul 2016 14:59:04 +0000
Message-ID: <16752.c232074838@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232074838
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to have a look at the issue with our existing android studio. This time I tried starting with a clean state (I hope this is enough... at least it's enough to force the the setup wizard on the next run):

```
rm -rf ~/Android* ~/.AndroidStudio*
```

At startup the wizard complains that /nix/store/.../libexec/android-sdk-linux is not writeable. I point it to ~/android-sdk-linux instead and the setup continues. Like the fhs-version, this one also is "Unable to run mksdcard SDK tool", presumably due to missing 32-bit libs.

I continued on and created a new / empty project. This time however, there are _no build errors_ and I see a preview of the application (I don't think it's the real emulator) in the middle of the IDE.

What were the issues with android-studio again??
