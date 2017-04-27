From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [QUESTION] acpid handlers not working
Date: Thu, 27 Apr 2017 08:34:20 +0000
Message-ID: <25248.c297649656@nixpkgs.nixlore.dev>
In-Reply-To: <25248@nixpkgs.nixlore.dev>
References: <25248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25248#issuecomment-297649656
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, after a thought last night, I woke up this morning and replaced the power button even command with a simple echo to file:
```
  services.acpid = {
    powerEventCommands = ''
    echo "Power button pressed" > /tmp/pwrbtn
    '';
  };
```
And, alas; the file is there after pressing the power button... so obviously this is in fact an error on my part with the scripts! I'll close this off.
