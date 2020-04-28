From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Tue, 28 Apr 2020 20:24:35 +0000
Message-ID: <85875.c620835209@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-620835209
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command didn't work, but `nixos-option 'fileSystems'` did.  Output below; nothing is jumping out at me.  That is a useful command I was unaware of, thank you for bringing it to my attention.

Formatted value:
```
{
    "/" = {
        _module = {
            args = {
                name = "/";
            };
            check = true;
        };
        autoFormat = false;
        autoResize = false;
        device = "rpool";
        encrypted = {
            blkDev = null;
            enable = false;
            keyFile = null;
            label = null;
        };
        formatOptions = "";
        fsType = "zfs";
        label = null;
        mountPoint = "/";
        neededForBoot = false;
        noCheck = false;
        options = [ "defaults" ];
    };
    "/data2" = {
        _module = {
            args = {
                name = "/data2";
            };
            check = true;
        };
        autoFormat = false; 
        autoResize = false; 
        device = "/dev/disk/by-uuid/9b4b60a5-b642-4b97-90c4-72282ed5dfa2"; 
        encrypted = {
            blkDev = null; 
            enable = false; 
            keyFile = null; 
            label = null; 
        };
        formatOptions = ""; 
        fsType = "btrfs"; 
        label = null; 
        mountPoint = "/data2"; 
        neededForBoot = false; 
        noCheck = false; 
        options = [ "defaults" ];
    };
}
```
Raw output:
```
[root@charon:~]# nixos-option  'fileSystems'
Value:
{ "/" = { _module = { args = { name = "/"; }; check = true; }; autoFormat = false; autoResize = false; device = "rpool"; encrypted = { blkDev = null; enable = false; keyFile = null; label = null; }; formatOptions = ""; fsType = "zfs"; label = null; mountPoint = "/"; neededForBoot = false; noCheck = false; options = [ "defaults" ]; }; "/data2" = { _module = { args = { name = "/data2"; }; check = true; }; autoFormat = false; autoResize = false; device = "/dev/disk/by-uuid/9b4b60a5-b642-4b97-90c4-72282ed5dfa2"; encrypted = { blkDev = null; enable = false; keyFile = null; label = null; }; formatOptions = ""; fsType = "btrfs"; label = null; mountPoint = "/data2"; neededForBoot = false; noCheck = false; options = [ "defaults" ]; }; }

Default:
{ }

Example:
{ _type = "literalExample"; text = "{\n  \"/\".device = \"/dev/hda1\";\n  \"/data\" = {\n    device = \"/dev/hda2\";\n    fsType = \"ext3\";\n    options = [ \"data=journal\" ];\n  };\n  \"/bigdisk\".label = \"bigdisk\";\n}\n"; }

Description:

"The file systems to be mounted. It must include an entry for\nthe root directory (<literal>mountPoint = \"/\"</literal>). Each\nentry in the list is an attribute set with the following fields:\n<literal>mountPoint</literal>, <literal>device</literal>,\n<literal>fsType</literal> (a file system type recognised by\n<command>mount</command>; defaults to\n<literal>\"auto\"</literal>), and <literal>options</literal>\n(the mount options passed to <command>mount</command> using the\n<option>-o</option> flag; defaults to <literal>[ \"defaults\" ]</literal>).\n\nInstead of specifying <literal>device</literal>, you can also\nspecify a volume label (<literal>label</literal>) for file\nsystems that support it, such as ext2/ext3 (see <command>mke2fs\n-L</command>).\n"

Declared by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/tasks/filesystems.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/tasks/encrypted-devices.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/stage-1.nix"

Defined by:
  "/etc/nixos/hardware-configuration.nix"
```
/etc/fstab:
```
[root@charon:~]# cat /etc/fstab 
# This is a generated file.  Do not edit!
#
# To make changes, edit the fileSystems and swapDevices NixOS options
# in your /etc/nixos/configuration.nix file.

# Filesystems.
rpool / zfs defaults 0 0


# Swap devices.
```
