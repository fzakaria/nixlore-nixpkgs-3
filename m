From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus: all files in sftp mountpoint are application/octet-stream
Date: Fri, 04 Oct 2019 12:29:38 +0000
Message-ID: <70236.c538376410@nixpkgs.nixlore.dev>
In-Reply-To: <70236@nixpkgs.nixlore.dev>
References: <70236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70236#issuecomment-538376410
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a Nautilus issue.
See the below, content-type is wrong here as well.

```bash
$ gio info sftp://manu@******/home/manu/mirrored/Pictures/signature/signature.png

display name: signature.png
edit name: signature.png
name: signature.png
type: regular
size:  35977
uri: sftp://manu@******/home/manu/mirrored/Pictures/signature/signature.png
attributes:
  standard::type: 1
  standard::name: signature.png
  standard::display-name: signature.png
  standard::edit-name: signature.png
  standard::icon: application-octet-stream, application-x-generic, application-octet-stream-symbolic, application-x-generic-symbolic
  standard::content-type: application/octet-stream
  standard::fast-content-type: application/octet-stream
  standard::size: 35977
  standard::symbolic-icon: application-octet-stream-symbolic, application-x-generic-symbolic, application-octet-stream, application-x-generic
  etag::value: 1428150303
  id::filesystem: sftp:host=******,user=manu
  access::can-read: TRUE
  access::can-write: TRUE
  access::can-execute: FALSE
  access::can-trash: FALSE
  time::modified: 1428150303
  time::access: 1436873436
  unix::mode: 33188
  unix::uid: 1001
  unix::gid: 1001
```
