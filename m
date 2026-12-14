From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: slightly loosen systemd unit hardening
Date: Mon, 14 Dec 2026 14:26:43 +0000
Message-ID: <601792.c7702296031@nixpkgs.nixlore.dev>
In-Reply-To: <601792@nixpkgs.nixlore.dev>
References: <601792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601792#issuecomment-7702296031
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fun, looked into why this happens.

PaperMC gives a [COPY_ATTRIBUTES](https://github.com/PaperMC/Paper/blob/main/paper-server/src/main/java/io/papermc/paper/world/migration/WorldMigrationSupport.java#L190) on a `Files.copy` call.

... Which `fchown`s in the JVM https://github.com/openjdk/jdk25u/blob/master/src/java.base/unix/classes/sun/nio/fs/UnixFileSystem.java#L423

EPERM appears to be harmless for that exact case, it just dismisses `chown` and does the rest fine. I think you're right and chown should still be blacklisted, the server has no use for it, and no sane plugin would either.
