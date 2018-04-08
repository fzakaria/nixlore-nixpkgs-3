From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03] Freeorion : Multiple issues with loading the game.
Date: Sun, 08 Apr 2018 22:47:05 +0000
Message-ID: <38615.c379589002@nixpkgs.nixlore.dev>
In-Reply-To: <38615@nixpkgs.nixlore.dev>
References: <38615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38615#issuecomment-379589002
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a workaround for the issue, problems stops if in "Options"->"Other", the option "Create Binary Save Files" is ticked (ON).

This reminds me of: https://github.com/freeorion/freeorion/issues/1061  which might indicate problems with boost serialization. Might be Nixos-only.

The save file in non-binary(default) mode has these fields:
```
<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>
<!DOCTYPE boost_serialization>
<boost_serialization signature="serialization::archive" version="16">
...XML text data here...
<compressed_str>
...!! encrypted binary data here...
</compressed_str>
</boost_serialization>
```
The XML text data block is looking fine, but encrypted data could be corrupted.
