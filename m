From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Tue, 30 Dec 2025 21:27:05 +0000
Message-ID: <475318.c3700600992@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3700600992
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251230212705.OT_jHgWq3J0zdoG1AxmtY_tUmxUkx69i5FWOcAK32U0@z>

I played a bit with the Darwin build in a VM and there seems to be an issue with the `apple-sdk` version as it is getting set by `buildMozillaMach` based off the version of the Firefox browser. The problem is that Waterfox doesn't share the same versioning system as Firefox and will always lead to version 14...
```nix
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    (
      if lib.versionAtLeast version "145" then
        apple-sdk_26
      else if lib.versionAtLeast version "138" then
        apple-sdk_15
      else
        apple-sdk_14
    )
  ```
Adding `apple-sdk_15` to the `extraBuildInputs` seems to fix the build. I couldn't test the full build as I was runningit in a VM theirfor the build would've taken a very long time. I hope this approach is ok :D
