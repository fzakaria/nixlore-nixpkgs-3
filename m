From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Wed, 15 Apr 2020 10:23:20 +0000
Message-ID: <71770.c613953810@nixpkgs.nixlore.dev>
In-Reply-To: <71770@nixpkgs.nixlore.dev>
References: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770#issuecomment-613953810
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So after you build the image using the command:
> 
> ```
> nix-build -A amazonImage.x86_64-linux nixos/release.nix
> ```
> 
> You can use the script here to upload it to your AWS.
> [create-amis.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/create-amis.sh)
> 
> The modifications in the script should be made here:
> 
> ```
> state_dir=$HOME/amis/ec2-images
> home_region=eu-west-1
> bucket=nixos-amis
> 
> regions=(eu-west-1 eu-west-2 eu-west-3 eu-central-1 eu-north-1
>          us-east-1 us-east-2 us-west-1 us-west-2
>          ca-central-1
>          ap-southeast-1 ap-southeast-2 ap-northeast-1 ap-northeast-2
>          ap-south-1 ap-east-1
>          sa-east-1)
> ```
> 
> You can probably leave the `state_dir` untouched. It's just used to save the upload progress, task_id, snapshot_id etc. So it can be anywhere that is accessible.
> 
> `home_region` should be the AWS home region of your choice.
> 
> `bucket` is the name of the S3 bucket you want to upload to. Make sure you created a bucket for that.
> 
> `regions` is a bunch of other regions you want your AMI to be uploaded to that is not the home region. I just left it the same with my home region tho and it worked...
> 
> There is another line at line 38:
> 
> ```
> store_path=$1
> ```
> 
> Note that this is using a command-line argument, so you can pass the `store_path` like this: `create-amis.sh BUILT_IMAGE_PATH`. This is the folder where your image is stored. To be clear, as long as your store path allow the script to access the `image-info.json` file in the following way, then it should be fine.
> 
> `store_path/nix-support/image-info.json`
> 
> After that, you should be able to execute the script and the custom AMI can be found is AMIs tabs in your EC2 management page. You can choose to launch it on AWS Console or using AWS CLI.
> 
> If you decided to do it manually. Then here is the summary of what needs to be done:
> 
>     1. Upload the Image to S3
> 
>     2. Import as Snapshot from S3
> 
>     3. Register the Snapshot.
> 
>     4. Launch the Snapshot.
> 
> 
> I was having that error coz I forgot to register the snapshot. And register the snapshot gives it an EBS volume, and this created the fstab.

Thank you very much, it has indeed worked :).
