From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Wed, 14 Aug 2019 11:22:38 +0000
Message-ID: <64607.c521206397@nixpkgs.nixlore.dev>
In-Reply-To: <64607@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#issuecomment-521206397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can confirm that opening RAW files through the file dialogue no longer works but the send to GIMP button in UFRaw seems to still require the plug-in:

I downloaded https://raw.pixls.us/getfile.php/2835/nice/Apple%20-%20iPhone%208%20-%2016bit%20(4:3).dng, opened it in UFRaw, started GIMP, and clicked the GIMP icon in the bottom right of UFRaw window.

When running GIMP without ufraw plug-in, I get the following error:
```
Opening '/tmp/Apple - iPhone 8 - 16bit (4_3).dng_0LQE6Z.ufraw' failed: Could not open '/tmp/Apple - iPhone 8 - 16bit (4_3).dng_0LQE6Z.ufraw' for reading: root element is not <svg>
```
With the plug-in, It opens the file fine, only complaining about:
```
Calling error for procedure 'plug-in-metadata-decode-exif':
Procedure 'plug-in-metadata-decode-exif' not found
```
