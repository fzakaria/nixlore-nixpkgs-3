From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Fri, 13 Sep 2019 14:35:04 +0000
Message-ID: <62635.c531261538@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-531261538
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sundials@sundials:~/nixpkgs/nixos/maintainers/scripts/azure$ az vm create   --name "testVM"   --resource-group "${group}"   --os-disk-size-gb "100"   --image "${azsigimage}"   --admin-username "${USER}"   --location "WestCentralUS"   --ssh-key-values "$(ssh-add -L)"
Querying the image of '{
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos-user-vhds",
  "properties": {
    "provisioningState": "Succeeded"
  },
  "tags": null,
  "type": "Microsoft.Resources/resourceGroups"
}
{
  "description": null,
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/galleries/nixosvhds",
  "identifier": {
    "uniqueName": "9ea70aed-5274-4570-acd6-7066d8382e36-NIXOSVHDS"
  },
  "location": "westus2",
  "name": "nixosvhds",
  "provisioningState": "Succeeded",
  "resourceGroup": "nixos-user-vhds",
  "tags": {},
  "type": "Microsoft.Compute/galleries"
}
{
  "description": null,
  "disallowed": null,
  "endOfLifeDate": null,
  "eula": null,
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/galleries/nixosvhds/images/nixos",
  "identifier": {
    "offer": "nixos",
    "publisher": "nixos",
    "sku": "nixos"
  },
  "location": "westus2",
  "name": "nixos",
  "osState": "Generalized",
  "osType": "Linux",
  "privacyStatementUri": null,
  "provisioningState": "Succeeded",
  "purchasePlan": null,
  "recommended": null,
  "releaseNoteUri": null,
  "resourceGroup": "nixos-user-vhds",
  "tags": {},
  "type": "Microsoft.Compute/galleries/images"
}' failed for an error 'Operation failed with status: 'Bad Request'. Details: 400 Client Error: Bad Request for url: https://management.azure.com/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/providers/Microsoft.Compute/locations/WestCentralUS/publishers/%7B%0A%20%20%22id%22/artifacttypes/vmimage/offers/%20%22%2Fsubscriptions%2F9ea70aed-5274-4570-acd6-7066d8382e36%2FresourceGroups%2Fnixos-user-vhds%22%2C%0A%20%20%22location%22/skus/%20%22westus2%22%2C%0A%20%20%22managedBy%22/versions/%20null%2C%0A%20%20%22name%22?api-version=2019-03-01'. Configuring plan settings will be skipped
Deployment failed. Correlation ID: d74f3f7e-9a74-4388-a347-5e8a8b1d9f25. {
  "error": {
    "code": "InvalidParameter",
    "message": "The value of parameter imageReference.publisher is invalid.",
    "target": "imageReference.publisher"
  }
}
```
