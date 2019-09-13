From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Fri, 13 Sep 2019 09:21:15 +0000
Message-ID: <62635.c531166394@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-531166394
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replace `./az.sh` by `az` and `azcopy` by `azure-storage-azcopy`. I am not sure what to do about the unrecognised flag.

```
sundials@sundials:~/nixpkgs/nixos/maintainers/scripts/azure$ azimage="$(group=nixos-user-vhds ./create-image.sh "${imagename}" "${source}")"
+ set -euo pipefail
+ group=nixos-user-vhds
+ size=50
+ location=westus2
+ diskname=nixos_1903_20190911_103149
+ shift
+ source='https://md-mr3x0kwh0vs4.blob.core.windows.net/cl4lqwtjlfjz/abcd?sv=2017-04-17&sr=b&si=f23dad83-cb40-4e7d-8f58-2be43113a97a&sig=SWdIsY7GJTT08LFCqpOKMxLWRAHx6PBJDk1ibdI5Wkw%3D'
+ shift
+ az group create --name nixos-user-vhds --location westus2
+ az disk create --resource-group nixos-user-vhds --name nixos_1903_20190911_103149 --size-gb 50 --for-upload true
+ timeout=3600
++ az disk grant-access --access-level Write --resource-group nixos-user-vhds --name nixos_1903_20190911_103149 --duration-in-seconds 3600
++ jq -r .accessSas
+ sasurl='https://md-impexp-lkfdfxjnc3dt.blob.core.windows.net/l2jtddx22vgj/abcd?sv=2017-04-17&sr=b&si=00dbabd0-4c83-459b-9ff7-d172a5a4cfe3&sig=tb42ljW6lVAzXWVcLsNM%2FYKXyFTFbzzhu6jB6FLELsc%3D'
+ azure-storage-azcopy copy 'https://md-mr3x0kwh0vs4.blob.core.windows.net/cl4lqwtjlfjz/abcd?sv=2017-04-17&sr=b&si=f23dad83-cb40-4e7d-8f58-2be43113a97a&sig=SWdIsY7GJTT08LFCqpOKMxLWRAHx6PBJDk1ibdI5Wkw%3D' 'https://md-impexp-lkfdfxjnc3dt.blob.core.windows.net/l2jtddx22vgj/abcd?sv=2017-04-17&sr=b&si=00dbabd0-4c83-459b-9ff7-d172a5a4cfe3&sig=tb42ljW6lVAzXWVcLsNM%2FYKXyFTFbzzhu6jB6FLELsc%3D' --blob-type PageBlob
Error: unknown flag: --blob-type
Usage:
  azcopy copy [source] [destination] [flags]

Aliases:
  copy, cp, c

Examples:
Upload a single file:
  - azcopy cp "/path/to/file.txt" "https://[account].blob.core.windows.net/[container]/[path/to/blob]?[SAS]"

Upload a single file through piping(block blob only):
  - cat "/path/to/file.txt" | azcopy cp "https://[account].blob.core.windows.net/[container]/[path/to/blob]?[SAS]"

Upload an entire directory:
  - azcopy cp "/path/to/dir" "https://[account].blob.core.windows.net/[container]/[path/to/directory]?[SAS]" --recursive=true

Upload only files using wildcards:
  - azcopy cp "/path/*foo/*bar/*.pdf" "https://[account].blob.core.windows.net/[container]/[path/to/directory]?[SAS]"

Upload files and directories using wildcards:
  - azcopy cp "/path/*foo/*bar*" "https://[account].blob.core.windows.net/[container]/[path/to/directory]?[SAS]" --recursive=true

Download a single file:
  - azcopy cp "https://[account].blob.core.windows.net/[container]/[path/to/blob]?[SAS]" "/path/to/file.txt"

Download a single file through piping(blobs only):
  - azcopy cp "https://[account].blob.core.windows.net/[container]/[path/to/blob]?[SAS]" > "/path/to/file.txt"

Download an entire directory:
  - azcopy cp "https://[account].blob.core.windows.net/[container]/[path/to/directory]?[SAS]" "/path/to/dir" --recursive=true

Download files using wildcards:
  - azcopy cp "https://[account].blob.core.windows.net/[container]/foo*?[SAS]" "/path/to/dir"

Download files and directories using wildcards:
  - azcopy cp "https://[account].blob.core.windows.net/[container]/foo*?[SAS]" "/path/to/dir" --recursive=true


Flags:
      --block-blob-tier string        upload block blob to Azure Storage using this blob tier. (default "None")
      --block-size uint32             use this block(chunk) size when uploading/downloading to/from Azure Storage.
      --content-encoding string       upload to Azure Storage using this content encoding.
      --content-type string           specifies content type of the file. Implies no-guess-mime-type.
      --exclude string                exclude these files when copying. Support use of *.
      --follow-symlinks               follow symbolic links when uploading from local file system.
      --fromTo string                 optionally specifies the source destination combination. For Example: LocalBlob, BlobLocal, LocalBlobFS.
  -h, --help                          help for copy
      --log-level string              define the log verbosity for the log file, available levels: DEBUG, INFO, WARNING, ERROR, PANIC, and FATAL. (default "INFO")
      --metadata string               upload to Azure Storage with these key-value pairs as metadata.
      --no-guess-mime-type            this sets the content-type based on the extension of the file.
      --overwrite                     overwrite the conflicting files/blobs at the destination if this flag is set to true. (default true)
      --page-blob-tier string         upload page blob to Azure Storage using this blob tier. (default "None")
      --preserve-last-modified-time   only available when destination is file system.
      --recursive                     look into sub-directories recursively when uploading from local file system.
      --with-snapshots                include the snapshots. Only valid when the source is blobs.

```
