From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Mon, 05 Nov 2018 13:11:34 +0000
Message-ID: <49318.c435868552@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-435868552
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't suppose you could run quaternion under a debugger to extract a backtrace?

I wrote a simple test case to be a middle-ground between our environments, which results in this screenshot: ![screen](https://user-images.githubusercontent.com/42933/47999965-85e36500-e147-11e8-8046-ea4efa9f5797.png)

Test case:
```nix
import ./make-test.nix ({ pkgs, ...} : {
  name = "quaternion";

  machine =
    { pkgs, ... }: {
      imports = [ ./common/x11.nix ];
      environment.systemPackages = [ pkgs.quaternion ];
    };

  testScript =
    ''
      $machine->waitForX;

      $machine->execute("quaternion &");
      $machine->waitForWindow(qr/Login/);
      $machine->sendKeys('esc'); # dismiss login window

      # wait for focus to return to main window
      $machine->sleep(5);

      $machine->sendKeys('alt-h', 'a'); # open about screen
      $machine->waitForWindow(qr/^About/);
      $machine->sleep(1); # let the about screen render

      $machine->screenshot("screen");
    '';
})
```
